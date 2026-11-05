.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad26PCTempMouseControllerStateE:byte
extern unk_b73405:byte
extern unk_b73406:byte
extern unk_b73407:byte
extern unk_b73408:byte
extern unk_b73409:byte
extern unk_b7340a:byte
public _ZN24CControllerConfigManager21StoreMouseButtonStateE13eMouseButtonsb
public loc_52da45
public loc_52da57
public loc_52da69
public loc_52da7a
public loc_52da8c
public loc_52da9e
public loc_52daac
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager21StoreMouseButtonStateE13eMouseButtonsb:
mov eax, dword ptr [esp + 4]
cmp eax, 1
jne short loc_52da45
mov al, byte ptr [esp + 8]
mov byte ptr ds:[_ZN4CPad26PCTempMouseControllerStateE], al
ret 8
loc_52da45:
cmp eax, 2
jne short loc_52da57
mov cl, byte ptr [esp + 8]
mov byte ptr ds:[unk_b73406], cl
ret 8
loc_52da57:
cmp eax, 3
jne short loc_52da69
mov dl, byte ptr [esp + 8]
mov byte ptr ds:[unk_b73405], dl
ret 8
loc_52da69:
cmp eax, 4
jne short loc_52da7a
mov al, byte ptr [esp + 8]
mov byte ptr ds:[unk_b73407], al
ret 8
loc_52da7a:
cmp eax, 5
jne short loc_52da8c
mov cl, byte ptr [esp + 8]
mov byte ptr ds:[unk_b73408], cl
ret 8
loc_52da8c:
cmp eax, 6
jne short loc_52da9e
mov dl, byte ptr [esp + 8]
mov byte ptr ds:[unk_b73409], dl
ret 8
loc_52da9e:
cmp eax, 7
jne short loc_52daac
mov al, byte ptr [esp + 8]
mov byte ptr ds:[unk_b7340a], al
loc_52daac:
ret 8
db 090h
.text ends
end
