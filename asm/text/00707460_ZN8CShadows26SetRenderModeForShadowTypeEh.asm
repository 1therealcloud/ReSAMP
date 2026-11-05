.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _ZN8CShadows26SetRenderModeForShadowTypeEh
public loc_707472
public loc_70748f
public loc_7074ac
public loc_7074c9
public loc_7074cc
.text segment byte public use32 'CODE'
_ZN8CShadows26SetRenderModeForShadowTypeEh:
movzx eax, byte ptr [esp + 4]
dec eax
cmp eax, 7
db 077h,05Eh ; ja 0x7074c9
db 0FFh,024h,085h,0CCh,074h,070h,00h ; jmp dword ptr [eax*4 + 0x7074cc]
loc_707472:
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
add esp, 010h
ret
loc_70748f:
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [eax + 020h]
add esp, 010h
ret
loc_7074ac:
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 4
push 0Bh
call dword ptr [edx + 020h]
add esp, 010h
loc_7074c9:
ret
db 08Bh,0FFh
loc_7074cc:
dd offset loc_707472
db 08Fh,074h,070h,00h,0ACh,074h,070h,00h,072h,074h,070h,00h,072h,074h,070h,00h
db 072h,074h,070h,00h,0C9h,074h,070h,00h,072h,074h,070h,00h,090h,090h,090h,090h
.text ends
end
