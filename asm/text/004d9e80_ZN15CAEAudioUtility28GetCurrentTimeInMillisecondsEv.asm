.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Frequency:byte
extern __ftol2:near
extern __imp__QueryPerformanceCounter@4:byte
extern unk_858c4c:byte
extern unk_b610f8:byte
extern unk_b610fc:byte
public _ZN15CAEAudioUtility28GetCurrentTimeInMillisecondsEv
.text segment byte public use32 'CODE'
_ZN15CAEAudioUtility28GetCurrentTimeInMillisecondsEv:
sub esp, 8
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
call dword ptr ds:[__imp__QueryPerformanceCounter@4]
db 0DFh,06Ch,024h,00h ; fild qword ptr [esp]
fild qword ptr ds:[Frequency]
mov ecx, dword ptr ds:[unk_b610f8]
mov eax, dword ptr ds:[unk_b610fc]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
fdivp st(1), st(0)
mov ecx, eax
and eax, 07FFFFFFFh
mov dword ptr [esp + 4], eax
and ecx, 080000000h
fmul dword ptr ds:[unk_858c4c]
db 0DFh,06Ch,024h,00h ; fild qword ptr [esp]
mov dword ptr [esp + 4], ecx
db 0C7h,044h,024h,00h,00h,00h,00h,00h ; mov dword ptr [esp], 0
db 0DFh,06Ch,024h,00h ; fild qword ptr [esp]
fchs
faddp st(1), st(0)
fsubp st(1), st(0)
add esp, 8
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
