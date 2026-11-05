.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
public _ZN9CPathFind8ShutdownEv
public loc_450961
public loc_45096f
public loc_45097d
.text segment byte public use32 'CODE'
_ZN9CPathFind8ShutdownEv:
push ecx
push ebx
push ebp
push esi
lea esi, [ecx + 0804h]
push edi
xor ebp, ebp
mov dword ptr [esp + 010h], esi
loc_450961:
lea edi, [ebp + 063A7h]
mov ebx, 8
lea esp, [esp]
loc_45096f:
cmp dword ptr [esi], 0
je short loc_45097d
push edi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_45097d:
add esi, 020h
add edi, 8
dec ebx
jne short loc_45096f
mov esi, dword ptr [esp + 010h]
inc ebp
add esi, 4
cmp ebp, 8
mov dword ptr [esp + 010h], esi
jl short loc_450961
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 0E1h,090h ; loope 0x45092f
nop
.text ends
end
