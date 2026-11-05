.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MenuNumber:byte
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem16CheckForSelectedEh
public loc_5807fd
.text segment byte public use32 'CODE'
_ZN11CMenuSystem16CheckForSelectedEh:
movzx eax, byte ptr [esp + 4]
mov cl, byte ptr [eax + MenuNumber]
test cl, cl
je short loc_5807fd
mov eax, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [eax + 0415h]
ret
loc_5807fd:
mov al, 09Dh
ret
.text ends
end
