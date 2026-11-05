.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9254c:byte
public __rpWorldRegisterWorld
public loc_74f139
.text segment byte public use32 'CODE'
__rpWorldRegisterWorld:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9254c]
push 040507h
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0144h]
add esp, 8
test eax, eax
je short loc_74f139
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
push esi
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
mov edx, dword ptr ds:[unk_c9254c]
mov esi, dword ptr ds:[_RwEngineInstance]
lea ecx, [eax + 8]
mov edx, dword ptr [edx + esi*1 + 4]
mov dword ptr [ecx], edx
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr ds:[unk_c9254c]
lea edx, [esi + edx*1 + 4]
pop esi
mov dword ptr [eax + 0Ch], edx
mov eax, dword ptr ds:[unk_c9254c]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [eax + edx*1 + 4]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9254c]
mov dword ptr [eax + edx*1 + 4], ecx
loc_74f139:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
