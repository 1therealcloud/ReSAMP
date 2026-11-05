.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CShoppingItem__ItemsSaved:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _savedPlayerShoppingItems:byte
public _ZN9CShopping19RestoreClothesStateEv
.text segment byte public use32 'CODE'
_ZN9CShopping19RestoreClothesStateEv:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
mov edx, dword ptr [ecx + 0480h]
push esi
push edi
mov edi, dword ptr [edx + 4]
mov ecx, 01Eh
mov esi, offset _savedPlayerShoppingItems
rep movsd
pop edi
mov byte ptr ds:[CShoppingItem__ItemsSaved], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
