.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__FindResourceW@12:byte
public FindResourceW
.text segment byte public use32 'CODE'
FindResourceW:
jmp dword ptr ds:[__imp__FindResourceW@12]
.text ends
end
