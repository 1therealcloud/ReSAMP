.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab74:byte
public _RpMatFXMaterialSetBumpMapCoefficient
public loc_812395
public loc_8123c4
.text segment byte public use32 'CODE'
_RpMatFXMaterialSetBumpMapCoefficient:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9ab74]
push ebx
xor bl, bl
push esi
mov esi, dword ptr [ecx + eax*1]
mov byte ptr [esp + 0Ch], bl
loc_812395:
mov edx, dword ptr [esp + 0Ch]
mov ecx, edx
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
cmp dword ptr [esi + ecx*8 + 014h], 1
je short loc_8123c4
inc bl
cmp bl, 2
mov byte ptr [esp + 0Ch], bl
jb short loc_812395
fld dword ptr [esp + 010h]
xor ecx, ecx
pop esi
fchs
fstp dword ptr [ecx + 0Ch]
pop ebx
ret
loc_8123c4:
fld dword ptr [esp + 010h]
and edx, 0FFh
fchs
lea edx, [edx + edx*2]
fstp dword ptr [esi + edx*8 + 0Ch]
lea ecx, [esi + edx*8]
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
