.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ExceptionInfo:byte
extern _WinMain@16:near
extern __SEH_epilog:near
extern __XcptFilter:near
extern ___crtGetEnvironmentStringsA:near
extern __amsg_exit:near
extern __c_exit:near
extern __cexit:near
extern __chkstk:near
extern __exit:near
extern __heap_init:near
extern __imp__GetCommandLineA@0:byte
extern __imp__GetModuleHandleA@4:byte
extern __imp__GetStartupInfoA@4:byte
extern __imp__GetVersionExA@4:byte
extern __ioinit:near
extern __mtinit:near
extern __setenvp:near
extern __try:near
extern _cinit:near
extern _exit:near
extern _fast_error_exit:near
extern sub_82beda:near
extern sub_82d88a:near
extern sub_82db26:near
extern unk_c9ac08:byte
extern unk_c9ac0c:byte
extern unk_c9ac10:byte
extern unk_c9ac14:byte
extern unk_c9ac18:byte
extern unk_c9ac50:byte
extern unk_c9c414:byte
public __CrtMain
public loc_8245d0
public loc_82460b
public loc_824610
public loc_824623
public loc_824631
public loc_824637
public loc_82464b
public loc_82465c
public loc_824675
public loc_82469b
public loc_8246ac
public loc_8246bf
public loc_8246e0
public loc_8246e3
public loc_824701
public loc_824708
public loc_82471c
public loc_82472e
public loc_824733
.text segment byte public use32 'CODE'
__CrtMain:
push 060h
push offset ExceptionInfo
call near ptr __try
mov edi, 094h
mov eax, edi
call near ptr __chkstk
mov dword ptr [ebp - 018h], esp
mov esi, esp
mov dword ptr [esi], edi
push esi
call dword ptr ds:[__imp__GetVersionExA@4]
mov ecx, dword ptr [esi + 010h]
mov dword ptr ds:[unk_c9ac08], ecx
mov eax, dword ptr [esi + 4]
mov dword ptr ds:[unk_c9ac14], eax
mov edx, dword ptr [esi + 8]
mov dword ptr ds:[unk_c9ac18], edx
mov esi, dword ptr [esi + 0Ch]
and esi, 07FFFh
mov dword ptr ds:[unk_c9ac0c], esi
cmp ecx, 2
je short loc_8245d0
or esi, 08000h
mov dword ptr ds:[unk_c9ac0c], esi
loc_8245d0:
shl eax, 8
add eax, edx
mov dword ptr ds:[unk_c9ac10], eax
xor esi, esi
push esi
mov edi, dword ptr ds:[__imp__GetModuleHandleA@4]
call edi
cmp word ptr [eax], 05A4Dh
jne short loc_82460b
mov ecx, dword ptr [eax + 03Ch]
add ecx, eax
cmp dword ptr [ecx], 04550h
jne short loc_82460b
movzx eax, word ptr [ecx + 018h]
cmp eax, 010Bh
je short loc_824623
cmp eax, 020Bh
je short loc_824610
loc_82460b:
mov dword ptr [ebp - 01Ch], esi
jmp short loc_824637
loc_824610:
cmp dword ptr [ecx + 084h], 0Eh
jbe short loc_82460b
xor eax, eax
cmp dword ptr [ecx + 0F8h], esi
jmp short loc_824631
loc_824623:
cmp dword ptr [ecx + 074h], 0Eh
jbe short loc_82460b
xor eax, eax
cmp dword ptr [ecx + 0E8h], esi
loc_824631:
setne al
mov dword ptr [ebp - 01Ch], eax
loc_824637:
push 1
call near ptr __heap_init
pop ecx
test eax, eax
jne short loc_82464b
push 01Ch
call near ptr _fast_error_exit
pop ecx
loc_82464b:
call near ptr __mtinit
test eax, eax
jne short loc_82465c
push 010h
call near ptr _fast_error_exit
pop ecx
loc_82465c:
call near ptr sub_82beda
mov dword ptr [ebp - 4], esi
call near ptr __ioinit
test eax, eax
jge short loc_824675
push 01Bh
call near ptr __amsg_exit
pop ecx
loc_824675:
call dword ptr ds:[__imp__GetCommandLineA@0]
mov dword ptr ds:[unk_c9c414], eax
call near ptr ___crtGetEnvironmentStringsA
mov dword ptr ds:[unk_c9ac50], eax
call near ptr sub_82db26
test eax, eax
jge short loc_82469b
push 8
call near ptr __amsg_exit
pop ecx
loc_82469b:
call near ptr __setenvp
test eax, eax
jge short loc_8246ac
push 9
call near ptr __amsg_exit
pop ecx
loc_8246ac:
call near ptr _cinit
mov dword ptr [ebp - 020h], eax
cmp eax, esi
je short loc_8246bf
push eax
call near ptr __amsg_exit
pop ecx
loc_8246bf:
mov dword ptr [ebp - 038h], esi
lea eax, [ebp - 064h]
push eax
call dword ptr ds:[__imp__GetStartupInfoA@4]
call near ptr sub_82d88a
mov dword ptr [ebp - 068h], eax
test byte ptr [ebp - 038h], 1
je short loc_8246e0
movzx eax, word ptr [ebp - 034h]
jmp short loc_8246e3
loc_8246e0:
push 0Ah
pop eax
loc_8246e3:
push eax
push dword ptr [ebp - 068h]
push esi
push esi
call edi
push eax
call near ptr _WinMain@16
mov edi, eax
mov dword ptr [ebp - 06Ch], edi
cmp dword ptr [ebp - 01Ch], esi
jne short loc_824701
push edi
call near ptr _exit
loc_824701:
call near ptr __cexit
jmp short loc_824733
loc_824708:
mov eax, dword ptr [ebp - 014h]
mov ecx, dword ptr [eax]
mov ecx, dword ptr [ecx]
mov dword ptr [ebp - 070h], ecx
push eax
push ecx
call near ptr __XcptFilter
pop ecx
pop ecx
ret
loc_82471c:
mov esp, dword ptr [ebp - 018h]
mov edi, dword ptr [ebp - 070h]
cmp dword ptr [ebp - 01Ch], 0
jne short loc_82472e
push edi
call near ptr __exit
loc_82472e:
call near ptr __c_exit
loc_824733:
or dword ptr [ebp - 4], 0FFFFFFFFh
mov eax, edi
lea esp, [ebp - 07Ch]
call near ptr __SEH_epilog
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
