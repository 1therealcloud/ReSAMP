.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Frequency:byte
extern _ZN15CAEAudioUtility28GetCurrentTimeInMillisecondsEv:near
extern __CIpow:near
extern __imp__GetLastError@0:byte
extern __imp__QueryPerformanceFrequency@4:byte
extern unk_85862c:byte
extern unk_86a438:byte
extern unk_b610f8:byte
extern unk_b610fc:byte
extern unk_b61100:byte
extern unk_b61104:byte
extern unk_b61108:byte
extern unk_b6110c:byte
extern unk_b61110:byte
public _ZN15CAEAudioUtility16StaticInitialiseEv
public loc_5b9830
public loc_5b987a
.text segment byte public use32 'CODE'
_ZN15CAEAudioUtility16StaticInitialiseEv:
push ecx
push esi
push edi
mov dword ptr ds:[unk_b61100], 0
mov dword ptr ds:[unk_b61104], 0C2C80000h
mov dword ptr ds:[unk_b61108], 03727C5ACh
mov esi, offset unk_b61110
mov dword ptr [esp + 8], 02Fh
mov edi, 030h
jmp short loc_5b9830
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5b9830:
fld qword ptr ds:[unk_86a438]
fild dword ptr [esp + 8]
call near ptr __CIpow
fdivr dword ptr ds:[unk_85862c]
mov edx, dword ptr [esp + 8]
dec edx
add esi, 8
dec edi
mov dword ptr [esp + 8], edx
fst dword ptr [esi - 8]
fldlg2
fxch st(1)
fyl2x
fstp dword ptr ds:[unk_b6110c]
jne short loc_5b9830
push offset Frequency
call dword ptr ds:[__imp__QueryPerformanceFrequency@4]
test eax, eax
pop edi
pop esi
jne short loc_5b987a
call dword ptr ds:[__imp__GetLastError@0]
loc_5b987a:
xor eax, eax
mov dword ptr ds:[unk_b610f8], eax
mov dword ptr ds:[unk_b610fc], eax
call near ptr _ZN15CAEAudioUtility28GetCurrentTimeInMillisecondsEv
mov dword ptr ds:[unk_b610f8], eax
mov dword ptr ds:[unk_b610fc], edx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
