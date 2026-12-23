---
external help file: JumpCloud-help.xml
Module Name: JumpCloud
online version: https://github.com/TheJumpCloud/support/wiki/
schema: 2.0.0
---

# Get-JCRole

## SYNOPSIS
Gets JumpCloud administrator roles.

## SYNTAX

### All (Default)
```
Get-JCRole [<CommonParameters>]
```

### ById
```
Get-JCRole -Id <String> [<CommonParameters>]
```

### ByName
```
Get-JCRole -Name <String> [<CommonParameters>]
```

## DESCRIPTION
Get-JCRole retrieves available administrator roles in JumpCloud, which can be used to inspect role permissions or obtain the execution_role_id required for JumpCloud Workflows.

## EXAMPLES

### EXAMPLE 1
```
Get-JCRole
```

### EXAMPLE 2
```
Get-JCRole -Name 'Administrator'
```

### EXAMPLE 3
```
Get-JCRole -Id '64f8a123b456c7890def1234'
```

## PARAMETERS

### -Id
The ID of the administrator role to retrieve.

```yaml
Type: System.String
Parameter Sets: ById
Aliases: _id

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
The Name of the administrator role to retrieve.

```yaml
Type: System.String
Parameter Sets: ByName
Aliases:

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
