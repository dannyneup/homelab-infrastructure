resource "github_repository" "this" {
  name       = var.repository.name
  auto_init  = true
  visibility = var.repository.visibility
}

resource "github_branch" "this" {
  for_each = toset(var.repository.branches)

  branch     = each.value
  repository = github_repository.this.name
}