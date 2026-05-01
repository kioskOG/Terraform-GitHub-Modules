# 🔐 Why NOT use PAT?

* ❌ Long-lived secrets
* ❌ Tied to a user
* ❌ Hard to rotate
* ❌ Bad for org-wide automation

👉 Instead use a **GitHub App** (machine identity, scoped, secure)


# 🚀 Step-by-Step Setup

---

## 🧩 Step 1: Create GitHub App

Go to:

👉 GitHub → Settings → Developer settings → GitHub Apps → New App

Fill:

* Name: `terraform-github-control-plane`
* Homepage: "https://github.com/pathly-org"
* Webhook: ❌ disable

---

## 🔐 Step 2: Set Permissions

Minimum required:

### Repository permissions:

* Contents → Read & Write
* Metadata → Read
* Administration → Read & Write
* Actions → Read & Write

### Organization permissions:

* Members → Read
* Administration → Read

👉 Adjust later if needed

---

## 🌍 Step 3: Install App

Install on:

* Your org (e.g. `my-org`)
* Or your user (for standalone)

👉 Select:

* “All repositories” (simplest initially)

---

## 🔑 Step 4: Generate Private Key

* 👉 GitHub → Settings → Developer settings → GitHub Apps → "terraform-github-control-plane" → “Private keys”
* Click **Generate**
* Download `.pem`

---

## 🧾 Step 5: Collect IDs

You need:

* App ID → from app settings
* Installation ID → from URL after install

Example:

```
https://github.com/organizations/<org-name>/settings/installations/<installation-id>
```

---

## 🧪 Step 6: Export Environment Variables

>> Move downloaded pem file to `~/.aws/terraform-app.pem` and export the variables

```bash
export GITHUB_APP_ID=<app-id>
export GITHUB_INSTALLATION_ID=<installation-id>
export GITHUB_APP_PEM_FILE=~/.aws/terraform-app.pem
```

---

## ⚙️ Step 7: Wire into Terragrunt (GLOBAL)

Update:

```hcl 
# live/live/terragrunt.hcl

# Generate the GitHub provider
generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite"
  contents  = <<EOF
provider "github" {
  owner = "pathly-org"

  app_auth {
    id              = "${get_env("GITHUB_APP_ID", "")}"
    installation_id = "${get_env("GITHUB_INSTALLATION_ID", "")}"
    pem_file        = file("${get_env("GITHUB_APP_PEM_FILE", "")}")
  }
}
EOF
}
```

---

# 🧪 Step 8: Test It

```bash
cd live/repos/my-org/repo-a
terragrunt init
terragrunt plan
```

If working:

* Terraform connects to GitHub
* Repo gets created

---

# ⚠️ Common Failures

## ❌ “403 Forbidden”

→ Missing permissions in app

---

## ❌ “Resource not found”

→ App not installed on org

---

## ❌ PEM file error

→ Wrong path or formatting

---

## ❌ Owner mismatch

→ Provider owner ≠ repo owner

---

# 🔐 Security Best Practices

## ✅ Store PEM securely

* Not in repo
* Use:

  * Vault
  * SSM
  * Secrets manager

---

## ✅ Rotate keys periodically

---

## ✅ Limit app permissions

Start broad → reduce later

---

# 🧠 Advanced Setup (Later)

You can evolve this into:

* Multi-org support
* Dynamic owner switching
* Per-module auth context

---

# 💬 Real Talk

Most people:

* Use PAT
* Hardcode tokens
* Forget rotation

That setup always breaks at scale.

---
