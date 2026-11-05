.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CCredits13RenderCreditsEv:near
extern _ZN8CCredits13bCreditsGoingE:byte
extern unk_ba67a4:byte
public _ZN8CCredits6RenderEv
public loc_53d5c7
.text segment byte public use32 'CODE'
_ZN8CCredits6RenderEv:
mov al, byte ptr ds:[_ZN8CCredits13bCreditsGoingE]
test al, al
je short loc_53d5c7
mov al, byte ptr ds:[unk_ba67a4]
test al, al
jne short loc_53d5c7
jmp near ptr _ZN8CCredits13RenderCreditsEv
loc_53d5c7:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
