.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern WSACleanup:near
extern WSAStartup:near
extern _ZN10CNetworkPC13sm_network_upE:byte
extern _exit:near
extern _printf:near
extern aNoUsableWinsock:byte
extern aStartingWinsock:byte
extern aWinsock_dllDoes:byte
public _ZN10CNetworkPC11InitNetworkEv
public loc_59cc0a
public loc_59cc31
.text segment byte public use32 'CODE'
_ZN10CNetworkPC11InitNetworkEv:
sub esp, 0190h
push offset aStartingWinsock
call near ptr _printf
add esp, 4
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push 0101h
call near ptr WSAStartup
test eax, eax
je short loc_59cc0a
push offset aNoUsableWinsock
call near ptr _printf
add esp, 4
push 1
call near ptr _exit
loc_59cc0a:
db 066h,08Bh,044h,024h,00h ; mov ax, word ptr [esp]
cmp al, 1
je short loc_59cc31
cmp ah, 1
je short loc_59cc31
push offset aWinsock_dllDoes
call near ptr _printf
add esp, 4
call near ptr WSACleanup
push 1
call near ptr _exit
loc_59cc31:
mov byte ptr ds:[_ZN10CNetworkPC13sm_network_upE], 1
mov al, 1
add esp, 0190h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
