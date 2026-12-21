Trivy Misconfiguration Report
{{ range . -}}
Target: {{ .Target }}
{{ range .Misconfigurations -}}
{{ .ID }} | {{ .Severity }} | {{ .Status }}
{{ end -}}
{{ end -}}