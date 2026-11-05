.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9a65c:byte
public sub_803dd0
.text segment byte public use32 'CODE'
sub_803dd0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr ds:[unk_c9a65c]
xor ecx, ecx
mov cl, byte ptr [eax]
add ecx, edx
mov edx, dword ptr ds:[_RwEngineInstance]
mov cl, byte ptr [ecx + edx*1 + 0Ch]
xor edx, edx
mov dl, byte ptr [eax + 1]
mov byte ptr [eax], cl
mov ecx, dword ptr ds:[unk_c9a65c]
add edx, ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dl, byte ptr [edx + ecx*1 + 0Ch]
xor ecx, ecx
mov cl, byte ptr [eax + 2]
mov byte ptr [eax + 1], dl
mov edx, dword ptr ds:[unk_c9a65c]
add ecx, edx
mov edx, dword ptr ds:[_RwEngineInstance]
mov cl, byte ptr [ecx + edx*1 + 0Ch]
mov byte ptr [eax + 2], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
