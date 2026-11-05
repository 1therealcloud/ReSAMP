.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9a65c:byte
public sub_802f70
.text segment byte public use32 'CODE'
sub_802f70:
mov eax, dword ptr ds:[unk_c9a65c]
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
mov edx, dword ptr [eax + ecx*1 + 4]
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], edx
mov ecx, dword ptr ds:[unk_c9a65c]
mov edx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [ecx + edx*1 + 8]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr ds:[unk_c9a65c]
mov esi, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [eax]
mov dword ptr [edx + esi*1 + 4], eax
mov eax, dword ptr [ecx]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
pop esi
mov dword ptr [edx + ecx*1 + 8], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
