.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _strcmp:near
public ?before@type_info@@QBEHABV1@@Z
.text segment byte public use32 'CODE'
?before@type_info@@QBEHABV1@@Z:
mov eax, dword ptr [esp + 4]
add ecx, 9
push ecx
add eax, 9
push eax
call near ptr _strcmp
pop ecx
pop ecx
xor ecx, ecx
test eax, eax
setg cl
mov eax, ecx
ret 4
db 08Dh,041h,08h,0C3h,08Bh,0C1h,0C7h,00h,0C4h,07Eh,088h,00h,0C2h,04h,00h,08Bh
db 0C1h,0C2h,04h,00h,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh
.text ends
end
