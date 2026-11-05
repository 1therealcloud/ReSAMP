.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN14CStreamingInfo9AddToListEPS_:near
extern unk_8e4c60:byte
extern unk_8e4cc6:byte
extern unk_8e4cd0:byte
public _ZN10CStreaming28SetMissionDoesntRequireModelEi
public loc_409ca0
public loc_409cdf
public loc_409ced
public loc_409d08
.text segment byte public use32 'CODE'
_ZN10CStreaming28SetMissionDoesntRequireModelEi:
push esi
mov esi, dword ptr [esp + 8]
jmp short loc_409ca0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_409ca0:
lea eax, [esi + esi*4]
shl eax, 2
mov dl, byte ptr [eax + unk_8e4cc6]
lea ecx, [eax + _ZN10CStreaming16ms_aInfoForModelE]
and dl, 0FBh
mov byte ptr [ecx + 6], dl
mov dl, byte ptr [eax + unk_8e4cc6]
test dl, 2
jne short loc_409ced
cmp byte ptr [eax + unk_8e4cd0], 1
jne short loc_409cdf
cmp word ptr [ecx], -1
jne short loc_409ced
mov eax, dword ptr ds:[unk_8e4c60]
push eax
call near ptr _ZN14CStreamingInfo9AddToListEPS_
jmp short loc_409ced
loc_409cdf:
test dl, 8
jne short loc_409ced
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_409ced:
cmp esi, 04E20h
jge short loc_409d08
mov ecx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx esi, word ptr [ecx + 0Ah]
add esi, 04E20h
jmp short loc_409ca0
loc_409d08:
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
