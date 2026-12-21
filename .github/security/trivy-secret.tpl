Trivy Secret Scanning Report
File | Rule | Severity | Lines
{{ range . -}}
{{ $target := .Target -}}
{{ range .Secrets -}}
{{ $target }} | {{ .RuleID }} | {{ .Severity }} | {{ .StartLine }}-{{ .EndLine }}
{{ end -}}
{{ end -}}