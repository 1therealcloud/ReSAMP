.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4ExitEv:near
extern _ZN10FxSystem_cD2Ev:near
extern _ZN6List_c10RemoveItemEP10ListItem_c:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern _ZdlPv:near
extern unk_a9ae9c:byte
public _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
public loc_4a9830
public loc_4a9840
public loc_4a9865
public loc_4a986b
public loc_4a9879
.text segment byte public use32 'CODE'
_ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:
push ecx
push ebx
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi + 8]
mov dword ptr [esp + 8], ecx
mov cl, byte ptr [eax + 01Bh]
xor ebx, ebx
test cl, cl
jle short loc_4a9879
push ebp
push esi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4a9830:
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + ebx*4]
mov esi, dword ptr [ecx + 020h]
test esi, esi
je short loc_4a986b
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4a9840:
cmp dword ptr [esi + 028h], edi
mov ebp, dword ptr [esi + 4]
jne short loc_4a9865
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [edx + 01Ch]
mov ecx, dword ptr [eax + ebx*4]
push esi
add ecx, 020h
call near ptr _ZN6List_c10RemoveItemEP10ListItem_c
push esi
mov ecx, offset unk_a9ae9c
call near ptr _ZN6List_c7AddItemEP10ListItem_c
loc_4a9865:
test ebp, ebp
mov esi, ebp
jne short loc_4a9840
loc_4a986b:
mov eax, dword ptr [edi + 8]
movsx ecx, byte ptr [eax + 01Bh]
inc ebx
cmp ebx, ecx
jl short loc_4a9830
pop esi
pop ebp
loc_4a9879:
mov ecx, dword ptr [esp + 8]
push edi
add ecx, 0Ch
call near ptr _ZN6List_c10RemoveItemEP10ListItem_c
mov ecx, edi
call near ptr _ZN10FxSystem_c4ExitEv
mov ecx, edi
call near ptr _ZN10FxSystem_cD2Ev
push edi
call near ptr _ZdlPv
add esp, 4
pop edi
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
