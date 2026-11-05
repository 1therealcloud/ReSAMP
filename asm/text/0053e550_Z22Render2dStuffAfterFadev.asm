.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RenderFontBuffer:near
extern _ZN4CHud13DrawAfterFadeEv:near
extern _ZN8CCredits13RenderCreditsEv:near
extern _ZN8CCredits13bCreditsGoingE:byte
extern _ZN9CMessages7DisplayEh:near
extern unk_ba67a4:byte
public _Z22Render2dStuffAfterFadev
public loc_53e57b
.text segment byte public use32 'CODE'
_Z22Render2dStuffAfterFadev:
call near ptr _ZN4CHud13DrawAfterFadeEv
push 0
call near ptr _ZN9CMessages7DisplayEh
add esp, 4
call near ptr RenderFontBuffer
mov al, byte ptr ds:[_ZN8CCredits13bCreditsGoingE]
test al, al
je short loc_53e57b
mov al, byte ptr ds:[unk_ba67a4]
test al, al
jne short loc_53e57b
jmp near ptr _ZN8CCredits13RenderCreditsEv
loc_53e57b:
ret
db 090h,090h,090h,090h
.text ends
end
