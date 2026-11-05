.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld14bIncludeBikersE:byte
extern _ZN6CWorld16bIncludeCarTyresE:byte
extern _ZN6CWorld16bIncludeDeadPedsE:byte
extern _ZN6CWorld17fWeaponSpreadRateE:byte
public _ZN6CWorld20ResetLineTestOptionsEv
.text segment byte public use32 'CODE'
_ZN6CWorld20ResetLineTestOptionsEv:
xor eax, eax
mov byte ptr ds:[_ZN6CWorld16bIncludeDeadPedsE], al
mov byte ptr ds:[_ZN6CWorld16bIncludeCarTyresE], al
mov byte ptr ds:[_ZN6CWorld14bIncludeBikersE], al
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], eax
mov dword ptr ds:[_ZN6CWorld17fWeaponSpreadRateE], eax
ret
db 090h,090h,090h,090h
.text ends
end
