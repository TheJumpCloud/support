---
external help file: JumpCloud-help.xml
Module Name: JumpCloud
online version: https://github.com/TheJumpCloud/support/wiki/
schema: 2.0.0
---

# Get-JCWorkflowTemplate

## SYNOPSIS
Gets JumpCloud workflow templates.

## SYNTAX

### All (Default)
```
Get-JCWorkflowTemplate [<CommonParameters>]
```

### ById
```
Get-JCWorkflowTemplate -Id <String> [<CommonParameters>]
```

### ByName
```
Get-JCWorkflowTemplate -Name <String> [<CommonParameters>]
```

### ByCategory
```
Get-JCWorkflowTemplate -Category <String> [<CommonParameters>]
```

## DESCRIPTION
Get-JCWorkflowTemplate retrieves workflow templates available in JumpCloud.
Supports filtering by Template ID, Name, Category, or listing all available templates.

## EXAMPLES

### EXAMPLE 1
```
Get-JCWorkflowTemplate
```

### EXAMPLE 2
```
Get-JCWorkflowTemplate -Id '64f8a123b456c7890def1234'
```

### EXAMPLE 3
```
Get-JCWorkflowTemplate -Name 'User Onboarding'
```

### EXAMPLE 4
```
Get-JCWorkflowTemplate -Category 'Identity Management'
```

## PARAMETERS

### -Category
The Category of workflow templates to retrieve.
Aliased to TemplateCategory.

```yaml
Type: System.String
Parameter Sets: ByCategory
Aliases: TemplateCategory

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
The ID of the workflow template to retrieve.
Aliased to TemplateID.

```yaml
Type: System.String
Parameter Sets: ById
Aliases: TemplateID, template_id

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Name
The Name of the workflow template to retrieve.
Aliased to TemplateName.

```yaml
Type: System.String
Parameter Sets: ByName
Aliases: TemplateName

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable. For more information, see [about_CommonParameters](http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

## RELATED LINKS
