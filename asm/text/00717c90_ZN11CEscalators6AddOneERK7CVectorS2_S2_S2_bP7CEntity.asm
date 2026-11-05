.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CEscalator10AddThisOneERK7CVectorS2_S2_S2_bP7CEntity:near
extern _ZN11CEscalators6aArrayE:byte
extern unk_c6ea20:byte
extern unk_c71420:byte
public _ZN11CEscalators6AddOneERK7CVectorS2_S2_S2_bP7CEntity
public loc_717c97
public loc_717caa
.text segment byte public use32 'CODE'
_ZN11CEscalators6AddOneERK7CVectorS2_S2_S2_bP7CEntity:
xor ecx, ecx
mov eax, offset unk_c6ea20
loc_717c97:
cmp byte ptr [eax], 0
je short loc_717caa
add eax, 0150h
inc ecx
cmp eax, offset unk_c71420
jl short loc_717c97
ret
loc_717caa:
mov eax, dword ptr [esp + 018h]
imul ecx, ecx, 0150h
mov edx, dword ptr [esp + 014h]
push eax
mov eax, dword ptr [esp + 014h]
push edx
mov edx, dword ptr [esp + 014h]
push eax
mov eax, dword ptr [esp + 014h]
push edx
mov edx, dword ptr [esp + 014h]
push eax
push edx
add ecx, offset _ZN11CEscalators6aArrayE
call near ptr _ZN10CEscalator10AddThisOneERK7CVectorS2_S2_S2_bP7CEntity
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
