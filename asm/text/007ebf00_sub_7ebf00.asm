.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z15RwMatrixDestroyP11RwMatrixTag:near
public sub_7ebf00
public loc_7ebf16
public loc_7ebf27
.text segment byte public use32 'CODE'
sub_7ebf00:
push esi
mov esi, dword ptr [esp + 8]
test byte ptr [esi], 1
jne short loc_7ebf16
mov eax, dword ptr [esi + 4]
push eax
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
add esp, 4
loc_7ebf16:
test byte ptr [esi], 2
jne short loc_7ebf27
mov ecx, dword ptr [esi + 8]
push ecx
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
add esp, 4
loc_7ebf27:
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0138h]
add esp, 4
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
