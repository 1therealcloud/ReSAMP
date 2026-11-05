.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10COcclusion17NumOccludersOnMapE:byte
extern _ZN10COcclusion25NumInteriorOccludersOnMapE:byte
extern unk_8d5d68:byte
extern unk_8d5d6c:byte
extern unk_8d5d70:byte
extern unk_8d5d74:byte
public _ZN10COcclusion4InitEv
.text segment byte public use32 'CODE'
_ZN10COcclusion4InitEv:
xor eax, eax
mov dword ptr ds:[_ZN10COcclusion17NumOccludersOnMapE], eax
mov dword ptr ds:[_ZN10COcclusion25NumInteriorOccludersOnMapE], eax
or eax, 0FFFFFFFFh
mov word ptr ds:[unk_8d5d68], ax
mov word ptr ds:[unk_8d5d6c], ax
mov word ptr ds:[unk_8d5d70], ax
mov word ptr ds:[unk_8d5d74], ax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
