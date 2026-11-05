.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtAnimAnimationDestroy:near
extern _RwEngineInstance:byte
extern unk_c978f4:byte
public _RpUVAnimDestroy
public loc_7cc0f1
.text segment byte public use32 'CODE'
_RpUVAnimDestroy:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + 040h]
dec ecx
mov dword ptr [eax + 040h], ecx
jne short loc_7cc0f1
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr ds:[unk_c978f4]
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
push ecx
call dword ptr [edx + 0148h]
push esi
call near ptr _RtAnimAnimationDestroy
add esp, 0Ch
loc_7cc0f1:
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
