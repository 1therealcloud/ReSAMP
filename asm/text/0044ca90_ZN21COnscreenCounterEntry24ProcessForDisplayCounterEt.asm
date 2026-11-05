.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern aD:byte
extern aDD_0:byte
extern sprintf:near
public _ZN21COnscreenCounterEntry24ProcessForDisplayCounterEt
public loc_44cab9
public loc_44cabd
public loc_44cae5
public loc_44caf7
.text segment byte public use32 'CODE'
_ZN21COnscreenCounterEntry24ProcessForDisplayCounterEt:
mov eax, dword ptr [ecx]
mov eax, dword ptr [eax + _ZN11CTheScripts11ScriptSpaceE]
xor edx, edx
test eax, eax
setl dl
push esi
dec edx
and edx, eax
mov ax, word ptr [esp + 8]
db 066h,03Dh,02h,00h ; cmp ax, 2
jne short loc_44cab9
mov esi, dword ptr [ecx + 4]
mov esi, dword ptr [esi + _ZN11CTheScripts11ScriptSpaceE]
jmp short loc_44cabd
loc_44cab9:
mov esi, dword ptr [esp + 8]
loc_44cabd:
movzx eax, ax
test eax, eax
jl short loc_44caf7
cmp eax, 1
jle short loc_44cae5
cmp eax, 2
jne short loc_44caf7
push esi
push edx
add ecx, 014h
push offset aDD_0
push ecx
call near ptr sprintf
add esp, 010h
pop esi
ret 4
loc_44cae5:
push edx
add ecx, 014h
push offset aD
push ecx
call near ptr sprintf
add esp, 0Ch
loc_44caf7:
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
