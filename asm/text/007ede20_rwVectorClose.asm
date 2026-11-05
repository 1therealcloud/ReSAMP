.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c97934:byte
extern unk_c97938:byte
public __rwVectorClose
public loc_7ede55
public loc_7ede7e
.text segment byte public use32 'CODE'
__rwVectorClose:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97934]
mov ecx, dword ptr [ecx + eax*1 + 4]
test ecx, ecx
je short loc_7ede55
push ecx
call dword ptr [eax + 0138h]
mov edx, dword ptr ds:[unk_c97934]
mov eax, dword ptr ds:[_RwEngineInstance]
add esp, 4
mov dword ptr [edx + eax*1 + 4], 0
mov eax, dword ptr ds:[_RwEngineInstance]
loc_7ede55:
mov ecx, dword ptr ds:[unk_c97934]
mov ecx, dword ptr [ecx + eax*1]
test ecx, ecx
je short loc_7ede7e
push ecx
call dword ptr [eax + 0138h]
mov edx, dword ptr ds:[unk_c97934]
mov eax, dword ptr ds:[_RwEngineInstance]
add esp, 4
mov dword ptr [edx + eax*1], 0
loc_7ede7e:
mov eax, dword ptr ds:[unk_c97938]
dec eax
mov dword ptr ds:[unk_c97938], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h
.text ends
end
