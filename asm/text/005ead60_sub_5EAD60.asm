.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EAD60
public loc_5ead76
.text segment byte public use32 'CODE'
_sub_5EAD60:
push edi
mov edi, dword ptr [esp + 8]
test edi, edi
je short loc_5ead76
push esi
mov esi, dword ptr [esp + 010h]
mov ecx, 5
rep movsd
pop esi
loc_5ead76:
pop edi
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
