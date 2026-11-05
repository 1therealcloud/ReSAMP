.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c924d8:byte
public _RpClumpGetNumCameras
public loc_749958
public loc_749968
.text segment byte public use32 'CODE'
_RpClumpGetNumCameras:
mov ecx, dword ptr [esp + 4]
xor eax, eax
push esi
push edi
lea edx, [ecx + 018h]
mov ecx, dword ptr [ecx + 018h]
cmp ecx, edx
je short loc_749968
mov esi, dword ptr ds:[unk_c924d8]
loc_749958:
mov edi, ecx
inc eax
sub edi, esi
sub edi, 4
je short loc_749968
mov ecx, dword ptr [ecx]
cmp ecx, edx
jne short loc_749958
loc_749968:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
