.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN11CTheScripts18bScriptHasFadedOutE:byte
extern _ZN4CPad6GetPadEi:near
extern _ZN7CCamera4FadeEfs:near
extern unk_b7ce74:byte
public _ZN15CMissionCleanup18DoFadeScrewUpCheckEv
public loc_46503f
.text segment byte public use32 'CODE'
_ZN15CMissionCleanup18DoFadeScrewUpCheckEv:
mov al, byte ptr ds:[_ZN11CTheScripts18bScriptHasFadedOutE]
test al, al
je short loc_46503f
mov al, byte ptr ds:[unk_b7ce74]
cmp al, 2
mov byte ptr ds:[_ZN11CTheScripts18bScriptHasFadedOutE], 0
je short loc_46503f
cmp al, 1
je short loc_46503f
push 1
push 03F000000h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4FadeEfs
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
and byte ptr [eax + 010Eh], 0DFh
loc_46503f:
ret
.text ends
end
