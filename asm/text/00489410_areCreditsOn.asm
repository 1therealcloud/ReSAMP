.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CCredits13bCreditsGoingE:byte
public _areCreditsOn
.text segment byte public use32 'CODE'
_areCreditsOn:
mov cl, byte ptr ds:[_ZN8CCredits13bCreditsGoingE]
xor eax, eax
test cl, cl
sete al
ret
db 090h,090h
.text ends
end
