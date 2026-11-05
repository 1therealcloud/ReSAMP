.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN14CStreamingInfo9AddToListEPS_:near
extern unk_8e4bb0:byte
extern unk_8e4c00:byte
extern unk_8e4c60:byte
extern unk_8e4cc6:byte
extern unk_8e4cd0:byte
public sub_40baa0
public loc_40bac0
public loc_40bb0d
public loc_40bb1b
public loc_40bb73
public loc_40bb81
public loc_40bb97
public loc_40bba6
.text segment byte public use32 'CODE'
sub_40baa0:
mov eax, dword ptr [esp + 4]
push edi
xor edi, edi
test eax, eax
jle near ptr loc_40bba6
push ebx
push esi
mov bl, 0FDh
jmp short loc_40bac0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_40bac0:
mov esi, dword ptr [edi*4 + unk_8e4c00]
test esi, esi
jl near ptr loc_40bb97
lea eax, [esi + esi*4]
shl eax, 2
mov dl, byte ptr [eax + unk_8e4cc6]
lea ecx, [eax + _ZN10CStreaming16ms_aInfoForModelE]
and dl, bl
mov byte ptr [ecx + 6], dl
mov dl, byte ptr [eax + unk_8e4cc6]
test dl, 4
jne short loc_40bb1b
cmp byte ptr [eax + unk_8e4cd0], 1
jne short loc_40bb0d
cmp word ptr [ecx], -1
jne short loc_40bb1b
mov eax, dword ptr ds:[unk_8e4c60]
push eax
call near ptr _ZN14CStreamingInfo9AddToListEPS_
jmp short loc_40bb1b
loc_40bb0d:
test dl, 8
jne short loc_40bb1b
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_40bb1b:
mov ecx, dword ptr [edi*4 + unk_8e4c00]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edx, word ptr [edx + 0Ah]
add edx, 04E20h
lea eax, [edx + edx*4]
shl eax, 2
mov cl, byte ptr [eax + unk_8e4cc6]
lea esi, [eax + _ZN10CStreaming16ms_aInfoForModelE]
and cl, bl
mov byte ptr [esi + 6], cl
mov cl, byte ptr [eax + unk_8e4cc6]
test cl, 4
jne short loc_40bb81
cmp byte ptr [eax + unk_8e4cd0], 1
jne short loc_40bb73
cmp word ptr [esi], -1
jne short loc_40bb81
mov eax, dword ptr ds:[unk_8e4c60]
push eax
mov ecx, esi
call near ptr _ZN14CStreamingInfo9AddToListEPS_
jmp short loc_40bb81
loc_40bb73:
test cl, 8
jne short loc_40bb81
push edx
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_40bb81:
mov eax, dword ptr ds:[unk_8e4bb0]
dec eax
mov dword ptr [edi*4 + unk_8e4c00], 0FFFFFFFFh
mov dword ptr ds:[unk_8e4bb0], eax
loc_40bb97:
mov eax, dword ptr [esp + 010h]
inc edi
cmp edi, eax
jl near ptr loc_40bac0
pop esi
pop ebx
loc_40bba6:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
