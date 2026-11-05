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
extern unk_8e4c20:byte
extern unk_8e4c60:byte
extern unk_8e4cc6:byte
extern unk_8e4cd0:byte
public _ZN10CStreaming30RemoveDodgyPedsFromRandomSlotsEv
public loc_40be70
public loc_40be8e
public loc_40becd
public loc_40bedb
public loc_40bf2f
public loc_40bf3d
public loc_40bf4e
public loc_40bf64
public loc_40bf6c
.text segment byte public use32 'CODE'
_ZN10CStreaming30RemoveDodgyPedsFromRandomSlotsEv:
push ebx
push esi
push edi
mov edi, offset unk_8e4c00
mov bl, 0FDh
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_40be70:
mov esi, dword ptr [edi]
lea eax, [esi - 057h]
cmp eax, 0AAh
db 0Fh,087h,0CEh,00h,00h,00h ; ja 0x40bf4e
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x40bf6c]
dd offset loc_40bf6c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x40bf64]
dd offset loc_40bf64
loc_40be8e:
lea eax, [esi + esi*4]
shl eax, 2
mov dl, byte ptr [eax + unk_8e4cc6]
lea ecx, [eax + _ZN10CStreaming16ms_aInfoForModelE]
and dl, bl
mov byte ptr [ecx + 6], dl
mov dl, byte ptr [eax + unk_8e4cc6]
test dl, 4
jne short loc_40bedb
cmp byte ptr [eax + unk_8e4cd0], 1
jne short loc_40becd
cmp word ptr [ecx], -1
jne short loc_40bedb
mov edx, dword ptr ds:[unk_8e4c60]
push edx
call near ptr _ZN14CStreamingInfo9AddToListEPS_
jmp short loc_40bedb
loc_40becd:
test dl, 8
jne short loc_40bedb
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_40bedb:
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edx, word ptr [ecx + 0Ah]
add edx, 04E20h
lea eax, [edx + edx*4]
shl eax, 2
mov cl, byte ptr [eax + unk_8e4cc6]
lea esi, [eax + _ZN10CStreaming16ms_aInfoForModelE]
and cl, bl
mov byte ptr [esi + 6], cl
mov cl, byte ptr [eax + unk_8e4cc6]
test cl, 4
jne short loc_40bf3d
cmp byte ptr [eax + unk_8e4cd0], 1
jne short loc_40bf2f
cmp word ptr [esi], -1
jne short loc_40bf3d
mov edx, dword ptr ds:[unk_8e4c60]
push edx
mov ecx, esi
call near ptr _ZN14CStreamingInfo9AddToListEPS_
jmp short loc_40bf3d
loc_40bf2f:
test cl, 8
jne short loc_40bf3d
push edx
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_40bf3d:
mov eax, dword ptr ds:[unk_8e4bb0]
dec eax
mov dword ptr [edi], 0FFFFFFFFh
mov dword ptr ds:[unk_8e4bb0], eax
loc_40bf4e:
add edi, 4
cmp edi, offset unk_8e4c20
db 0Fh,08Ch,013h,0FFh,0FFh,0FFh ; jl 0x40be70
pop edi
pop esi
pop ebx
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_40bf64:
dd offset loc_40be8e
dd offset loc_40bf4e
loc_40bf6c:
db 00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h,00h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,00h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
