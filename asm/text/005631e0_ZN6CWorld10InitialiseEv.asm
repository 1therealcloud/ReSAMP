.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld12bSecondShiftE:byte
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld14bIncludeBikersE:byte
extern _ZN6CWorld16bIncludeCarTyresE:byte
extern _ZN6CWorld16bIncludeDeadPedsE:byte
extern _ZN6CWorld17fWeaponSpreadRateE:byte
extern _ZN6CWorld19bDoingCarCollisionsE:byte
extern _ZN6CWorld20bForceProcessControlE:byte
extern _ZN6CWorld20bProcessCutsceneOnlyE:byte
extern _ZN6CWorld22bNoMoreCollisionTorqueE:byte
extern _ZN9CIplStore10InitialiseEv:near
public _ZN6CWorld10InitialiseEv
.text segment byte public use32 'CODE'
_ZN6CWorld10InitialiseEv:
xor eax, eax
mov byte ptr ds:[_ZN6CWorld19bDoingCarCollisionsE], al
mov byte ptr ds:[_ZN6CWorld22bNoMoreCollisionTorqueE], al
mov byte ptr ds:[_ZN6CWorld16bIncludeDeadPedsE], al
mov byte ptr ds:[_ZN6CWorld16bIncludeCarTyresE], al
mov byte ptr ds:[_ZN6CWorld14bIncludeBikersE], al
mov byte ptr ds:[_ZN6CWorld20bForceProcessControlE], al
mov byte ptr ds:[_ZN6CWorld20bProcessCutsceneOnlyE], al
mov byte ptr ds:[_ZN6CWorld12bSecondShiftE], al
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], eax
mov dword ptr ds:[_ZN6CWorld17fWeaponSpreadRateE], eax
jmp near ptr _ZN9CIplStore10InitialiseEv
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
