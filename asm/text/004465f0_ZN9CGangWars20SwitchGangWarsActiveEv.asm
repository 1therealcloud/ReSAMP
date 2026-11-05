.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CGangWars15bGangWarsActiveE:byte
extern _ZN9CGangWars17SetGangWarsActiveEb:near
public _ZN9CGangWars20SwitchGangWarsActiveEv
.text segment byte public use32 'CODE'
_ZN9CGangWars20SwitchGangWarsActiveEv:
mov dl, byte ptr ds:[_ZN9CGangWars15bGangWarsActiveE]
test dl, dl
sete al
push eax
call near ptr _ZN9CGangWars17SetGangWarsActiveEb
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
