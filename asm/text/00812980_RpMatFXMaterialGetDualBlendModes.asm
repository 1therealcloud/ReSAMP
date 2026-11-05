.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab74:byte
public _RpMatFXMaterialGetDualBlendModes
public loc_812995
public loc_8129b8
public loc_8129cd
.text segment byte public use32 'CODE'
_RpMatFXMaterialGetDualBlendModes:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9ab74]
push ebx
xor bl, bl
push esi
mov esi, dword ptr [ecx + eax*1]
mov byte ptr [esp + 0Ch], bl
loc_812995:
mov edx, dword ptr [esp + 0Ch]
mov ecx, edx
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
cmp dword ptr [esi + ecx*8 + 014h], 4
je short loc_8129cd
inc bl
cmp bl, 2
mov byte ptr [esp + 0Ch], bl
jb short loc_812995
xor ecx, ecx
loc_8129b8:
mov esi, dword ptr [esp + 010h]
mov edx, dword ptr [ecx + 4]
mov dword ptr [esi], edx
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [ecx + 8]
pop esi
mov dword ptr [edx], ecx
pop ebx
ret
loc_8129cd:
and edx, 0FFh
lea edx, [edx + edx*2]
lea ecx, [esi + edx*8]
jmp short loc_8129b8
db 090h,090h,090h,090h,090h
.text ends
end
