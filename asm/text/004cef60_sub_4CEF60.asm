.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAnimBlendStaticAssociation4InitEP7RpClumpP19CAnimBlendHierarchy:near
extern _vmt_85C6CC:byte
public _sub_4CEF60
.text segment byte public use32 'CODE'
_sub_4CEF60:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
or eax, 0FFFFFFFFh
mov word ptr [esi + 6], ax
mov word ptr [esi + 8], ax
xor eax, eax
mov word ptr [esi + 0Ah], ax
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [esp + 0Ch]
push eax
push ecx
mov ecx, esi
mov dword ptr [esi], offset _vmt_85C6CC
call near ptr _ZN27CAnimBlendStaticAssociation4InitEP7RpClumpP19CAnimBlendHierarchy
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
