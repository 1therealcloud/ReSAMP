.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _PlayerClothes:byte
extern _ZN10CStreaming14AddImageToListEPKcb:near
extern _ZN8CClothes15LoadClothesFileEv:near
extern _ZN8CClothes17ms_clothesImageIdE:byte
extern _ZN8CClothes20GetTextureDependencyEi:near
extern aModelsPlayer_i:byte
extern unk_bc12fc:byte
extern unk_bc1ca0:byte
public _ZN8CClothes4InitEv
public loc_5a80d5
public loc_5a80f1
.text segment byte public use32 'CODE'
_ZN8CClothes4InitEv:
xor ecx, ecx
or edx, 0FFFFFFFFh
loc_5a80d5:
push ecx
call near ptr _ZN8CClothes20GetTextureDependencyEi
add esp, 4
cmp eax, 0Ah
mov dword ptr [ecx*4 + unk_bc1ca0], edx
je short loc_5a80f1
mov dword ptr [eax*4 + _PlayerClothes], edx
loc_5a80f1:
inc ecx
cmp ecx, 012h
jl short loc_5a80d5
push 0
push offset aModelsPlayer_i
mov dword ptr ds:[unk_bc12fc], 0
call near ptr _ZN10CStreaming14AddImageToListEPKcb
add esp, 8
mov dword ptr ds:[_ZN8CClothes17ms_clothesImageIdE], eax
jmp near ptr _ZN8CClothes15LoadClothesFileEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
