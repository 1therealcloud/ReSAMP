.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _KeysNormal:byte
extern _KeysShifted:byte
public _RsKeyFromScanCode
public loc_619404
.text segment byte public use32 'CODE'
_RsKeyFromScanCode:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_619404
movzx eax, byte ptr [esp + 4]
mov al, byte ptr [eax + _KeysShifted]
ret
loc_619404:
movzx ecx, byte ptr [esp + 4]
mov al, byte ptr [ecx + _KeysNormal]
ret
.text ends
end
