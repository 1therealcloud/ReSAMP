.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CTheCarGenerators17CarGeneratorArrayE:byte
public CCarGenerator__Get
.text segment byte public use32 'CODE'
CCarGenerator__Get:
movzx eax, word ptr [esp + 4]
shl eax, 5
add eax, offset _ZN17CTheCarGenerators17CarGeneratorArrayE
ret
db 090h,090h
.text ends
end
