.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_b6f065:byte
public _ZN19COnscreenTimerEntry7ProcessEv
public loc_44cb86
public loc_44cbab
public loc_44cbb3
public loc_44cbb4
.text segment byte public use32 'CODE'
_ZN19COnscreenTimerEntry7ProcessEv:
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi]
test edi, edi
jbe near ptr loc_44cbb4
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ebp
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr [edi + _ZN11CTheScripts11ScriptSpaceE]
mov ebp, eax
mov eax, 010624DD3h
imul ecx
sar edx, 6
mov eax, edx
shr eax, 01Fh
add edx, eax
mov al, byte ptr [esi + 039h]
test al, al
je short loc_44cbab
sub ecx, ebp
mov dword ptr [edi + _ZN11CTheScripts11ScriptSpaceE], ecx
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + _ZN11CTheScripts11ScriptSpaceE]
test ecx, ecx
jge short loc_44cb86
pop ebp
mov dword ptr [eax + _ZN11CTheScripts11ScriptSpaceE], 0
pop edi
mov dword ptr [esi], 0
mov byte ptr [esi + 4], 0
mov byte ptr [esi + 038h], 0
pop esi
ret
loc_44cb86:
cmp edx, dword ptr [esi + 03Ch]
jae short loc_44cbb3
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne short loc_44cbb3
push 03F800000h
push 0
push 021h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
pop ebp
pop edi
pop esi
ret
loc_44cbab:
add ecx, ebp
mov dword ptr [edi + _ZN11CTheScripts11ScriptSpaceE], ecx
loc_44cbb3:
pop ebp
loc_44cbb4:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
