.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RtDictSchemaSetCurrentDict
.text segment byte public use32 'CODE'
_RtDictSchemaSetCurrentDict:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 014h], ecx
ret
db 090h,090h,090h,090h
.text ends
end
