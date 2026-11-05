.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CShopping17ms_numItemsInShopE:byte
public _sub_46A5B0
.text segment byte public use32 'CODE'
_sub_46A5B0:
mov eax, dword ptr ds:[_ZN9CShopping17ms_numItemsInShopE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
