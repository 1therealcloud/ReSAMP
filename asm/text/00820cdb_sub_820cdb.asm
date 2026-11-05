.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__LocalFree@4:byte
public sub_820cdb
.text segment byte public use32 'CODE'
sub_820cdb:
push dword ptr [esp + 4]
call dword ptr ds:[__imp__LocalFree@4]
ret
.text ends
end
