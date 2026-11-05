.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MenuNumber:byte
extern _ZN11CMenuSystem16CurrentMenuInUseE:byte
extern _ZN11CMenuSystem16num_menus_in_useE:byte
extern _ZN11CMenuSystem9MenuInUseE:byte
extern _ZdlPv:near
public _ZN11CMenuSystem13SwitchOffMenuEh
public loc_580796
public loc_5807a9
public loc_5807b9
.text segment byte public use32 'CODE'
_ZN11CMenuSystem13SwitchOffMenuEh:
push esi
movzx esi, byte ptr [esp + 8]
mov al, byte ptr [esi + MenuNumber]
test al, al
je short loc_5807b9
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
push eax
call near ptr _ZdlPv
mov dl, byte ptr ds:[_ZN11CMenuSystem16num_menus_in_useE]
add esp, 4
mov byte ptr [esi + MenuNumber], 0
mov cl, byte ptr ds:[MenuNumber]
dec dl
xor al, al
test cl, cl
mov byte ptr ds:[_ZN11CMenuSystem16num_menus_in_useE], dl
mov byte ptr ds:[_ZN11CMenuSystem16CurrentMenuInUseE], al
jne short loc_5807b9
loc_580796:
cmp al, 2
jge short loc_5807a9
inc al
movsx ecx, al
mov dl, byte ptr [ecx + MenuNumber]
test dl, dl
je short loc_580796
loc_5807a9:
cmp al, 2
mov byte ptr ds:[_ZN11CMenuSystem16CurrentMenuInUseE], al
jne short loc_5807b9
mov byte ptr ds:[_ZN11CMenuSystem16CurrentMenuInUseE], 0
loc_5807b9:
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
