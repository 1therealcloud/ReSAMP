.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859948:byte
public _ZN7CObject11SetIsStaticEb
public loc_5a07b7
public loc_5a07c0
.text segment byte public use32 'CODE'
_ZN7CObject11SetIsStaticEb:
mov al, byte ptr [esp + 4]
movzx edx, al
push esi
mov esi, dword ptr [ecx + 01Ch]
shl edx, 2
xor edx, esi
and edx, 4
xor esi, edx
test al, al
mov dword ptr [ecx + 01Ch], esi
pop esi
jne short loc_5a07c0
test byte ptr [ecx + 040h], 020h
je short loc_5a07c0
fld dword ptr [ecx + 0158h]
fcomp dword ptr ds:[unk_859948]
fnstsw ax
test ah, 5
jp short loc_5a07c0
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_5a07b7
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
and dword ptr [ecx + 040h], 0BFFFFFFFh
fstp dword ptr [ecx + 0158h]
ret 4
loc_5a07b7:
fld dword ptr [ecx + 010h]
fstp dword ptr [ecx + 0158h]
loc_5a07c0:
and dword ptr [ecx + 040h], 0BFFFFFFFh
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
