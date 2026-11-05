.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab74:byte
public _RpMatFXMaterialGetBumpMapFrame
public loc_812494
public loc_8124ba
.text segment byte public use32 'CODE'
_RpMatFXMaterialGetBumpMapFrame:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9ab74]
push ebx
xor bl, bl
mov edx, dword ptr [ecx + eax*1]
mov byte ptr [esp + 8], bl
loc_812494:
mov ecx, dword ptr [esp + 8]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], 1
je short loc_8124ba
inc bl
cmp bl, 2
mov byte ptr [esp + 8], bl
jb short loc_812494
xor eax, eax
pop ebx
mov eax, dword ptr [eax]
ret
loc_8124ba:
and ecx, 0FFh
pop ebx
lea ecx, [ecx + ecx*2]
lea eax, [edx + ecx*8]
mov eax, dword ptr [edx + ecx*8]
ret
db 090h,090h,090h,090h,090h
.text ends
end
