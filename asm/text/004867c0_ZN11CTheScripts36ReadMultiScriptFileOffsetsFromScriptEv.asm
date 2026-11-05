.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts14MainScriptSizeE:byte
extern _ZN11CTheScripts16MultiScriptArrayE:byte
extern _ZN11CTheScripts22NumberOfMissionScriptsE:byte
extern _ZN11CTheScripts24LargestMissionScriptSizeE:byte
extern _ZN11CTheScripts31NumberOfExclusiveMissionScriptsE:byte
extern _ZN11CTheScripts42LargestNumberOfMissionScriptLocalVariablesE:byte
extern unk_a49963:byte
extern unk_a49968:byte
public _ZN11CTheScripts36ReadMultiScriptFileOffsetsFromScriptEv
public loc_486820
public loc_486835
.text segment byte public use32 'CODE'
_ZN11CTheScripts36ReadMultiScriptFileOffsetsFromScriptEv:
mov eax, dword ptr ds:[unk_a49963]
mov eax, dword ptr [eax + unk_a49963]
add eax, offset unk_a49968
mov ecx, dword ptr [eax]
add eax, 4
add eax, 4
mov dx, word ptr [eax + 2]
mov dword ptr ds:[_ZN11CTheScripts14MainScriptSizeE], ecx
mov ecx, dword ptr [eax - 4]
add eax, 2
mov dword ptr ds:[_ZN11CTheScripts24LargestMissionScriptSizeE], ecx
mov cx, word ptr [eax - 2]
add eax, 2
mov word ptr ds:[_ZN11CTheScripts31NumberOfExclusiveMissionScriptsE], dx
mov edx, dword ptr [eax]
push esi
movsx esi, cx
mov dword ptr ds:[_ZN11CTheScripts42LargestNumberOfMissionScriptLocalVariablesE], edx
add eax, 4
xor edx, edx
test esi, esi
mov word ptr ds:[_ZN11CTheScripts22NumberOfMissionScriptsE], cx
jle short loc_486835
xor ecx, ecx
push edi
jmp short loc_486820
nop
nop
nop
loc_486820:
mov edi, dword ptr [eax]
add eax, 4
inc edx
mov dword ptr [ecx*4 + _ZN11CTheScripts16MultiScriptArrayE], edi
movzx ecx, dx
cmp ecx, esi
jl short loc_486820
pop edi
loc_486835:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
