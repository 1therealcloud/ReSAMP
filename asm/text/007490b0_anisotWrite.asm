.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
extern _anisotTextureOffset:byte
public _anisotWrite
public loc_7490e9
.text segment byte public use32 'CODE'
_anisotWrite:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_7490e9
cmp dword ptr [eax], 0
je short loc_7490e9
mov edx, dword ptr ds:[_anisotTextureOffset]
xor ecx, ecx
push esi
mov esi, dword ptr [esp + 8]
mov cl, byte ptr [edx + eax*1]
lea eax, [esp + 010h]
push 4
push eax
push esi
mov dword ptr [esp + 01Ch], ecx
call near ptr _RwStreamWriteInt32
add esp, 0Ch
neg eax
sbb eax, eax
and eax, esi
pop esi
ret
loc_7490e9:
xor eax, eax
ret
db 090h,090h,090h,090h
.text ends
end
