.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15ProcObjectMan_c12LoadDataFileEv:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
public _ZN15ProcObjectMan_c4InitEv
public loc_5a3eb7
.text segment byte public use32 'CODE'
_ZN15ProcObjectMan_c4InitEv:
push ebx
push ebp
push esi
push edi
mov edi, ecx
lea ebp, [edi + 04C08h]
lea esi, [edi + 02408h]
mov ebx, 0200h
loc_5a3eb7:
push esi
mov ecx, ebp
call near ptr _ZN6List_c7AddItemEP10ListItem_c
add esi, 014h
dec ebx
jne short loc_5a3eb7
mov ecx, edi
mov dword ptr [edi + 4], 0
call near ptr _ZN15ProcObjectMan_c12LoadDataFileEv
mov dword ptr [edi], 0
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
.text ends
end
