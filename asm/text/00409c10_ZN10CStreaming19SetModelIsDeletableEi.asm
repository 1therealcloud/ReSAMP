.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN14CStreamingInfo9AddToListEPS_:near
extern unk_8e4c60:byte
extern unk_8e4cc6:byte
extern unk_8e4cd0:byte
public _ZN10CStreaming19SetModelIsDeletableEi
public loc_409c54
public loc_409c62
.text segment byte public use32 'CODE'
_ZN10CStreaming19SetModelIsDeletableEi:
push esi
mov esi, dword ptr [esp + 8]
lea eax, [esi + esi*4]
shl eax, 2
mov dl, byte ptr [eax + unk_8e4cc6]
lea ecx, [eax + _ZN10CStreaming16ms_aInfoForModelE]
and dl, 0FDh
mov byte ptr [ecx + 6], dl
mov dl, byte ptr [eax + unk_8e4cc6]
test dl, 4
jne short loc_409c62
cmp byte ptr [eax + unk_8e4cd0], 1
jne short loc_409c54
cmp word ptr [ecx], -1
jne short loc_409c62
mov eax, dword ptr ds:[unk_8e4c60]
push eax
call near ptr _ZN14CStreamingInfo9AddToListEPS_
pop esi
ret
loc_409c54:
test dl, 8
jne short loc_409c62
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_409c62:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
