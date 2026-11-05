.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ControlsManager:byte
extern Pads:byte
extern _Z10CapturePadj:near
extern _ZN24CControllerConfigManager18AffectPadFromMouseEv:near
extern _ZN24CControllerConfigManager21AffectPadFromKeyBoardEv:near
extern _ZN24CControllerConfigManager27ClearSimButtonPressCheckersEv:near
extern _ZN4CPad11NewKeyStateE:byte
extern _ZN4CPad11OldKeyStateE:byte
extern _ZN4CPad11UpdateMouseEv:near
extern _ZN4CPad12TempKeyStateE:byte
extern _ZN4CPad6UpdateEs:near
extern unk_b7358c:byte
public _ZN4CPad10UpdatePadsEv
.text segment byte public use32 'CODE'
_ZN4CPad10UpdatePadsEv:
push esi
push edi
mov ecx, offset Pads
call near ptr _ZN4CPad11UpdateMouseEv
push 0
call near ptr _Z10CapturePadj
add esp, 4
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager27ClearSimButtonPressCheckersEv
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager21AffectPadFromKeyBoardEv
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager18AffectPadFromMouseEv
push 0
mov ecx, offset Pads
call near ptr _ZN4CPad6UpdateEs
push 1
mov ecx, offset unk_b7358c
call near ptr _ZN4CPad6UpdateEs
mov ecx, 09Ch
mov esi, offset _ZN4CPad11NewKeyStateE
mov edi, offset _ZN4CPad11OldKeyStateE
rep movsd
mov ecx, 09Ch
mov esi, offset _ZN4CPad12TempKeyStateE
mov edi, offset _ZN4CPad11NewKeyStateE
rep movsd
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
