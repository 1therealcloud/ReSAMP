.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab74:byte
public _RpMatFXMaterialGetBumpMapCoefficient
public loc_8124e4
public loc_81250d
.text segment byte public use32 'CODE'
_RpMatFXMaterialGetBumpMapCoefficient:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9ab74]
push ebx
xor bl, bl
mov edx, dword ptr [ecx + eax*1]
mov byte ptr [esp + 8], bl
loc_8124e4:
mov ecx, dword ptr [esp + 8]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], 1
je short loc_81250d
inc bl
cmp bl, 2
mov byte ptr [esp + 8], bl
jb short loc_8124e4
xor eax, eax
pop ebx
fld dword ptr [eax + 0Ch]
fchs
ret
loc_81250d:
and ecx, 0FFh
pop ebx
lea ecx, [ecx + ecx*2]
fld dword ptr [edx + ecx*8 + 0Ch]
lea eax, [edx + ecx*8]
fchs
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
