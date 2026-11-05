.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_65A110:near
public CTask_86F544__m28
public loc_65b089
.text segment byte public use32 'CODE'
CTask_86F544__m28:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_65b089
mov eax, dword ptr [esp + 4]
push eax
push 0516h
call near ptr dummy_65A110
ret 4
loc_65b089:
mov eax, dword ptr [ecx + 8]
ret 4
db 090h
.text ends
end
